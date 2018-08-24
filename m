From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mbrola: init at 3.0.1h
Date: Fri, 24 Aug 2018 13:54:14 +0000
Message-ID: <45580.c415765852@nixpkgs.nixlore.dev>
In-Reply-To: <45580@nixpkgs.nixlore.dev>
References: <45580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45580#issuecomment-415765852
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aske : since you are maintainer of espeak-ng, it could interesting you.
From eSpeak version 1.44 onwards, eSpeak calls the mbrola program directly, rather than passing phoneme data to it using a pipe :+1: 

$ espeak -v mb-fr1 "Hello world"
mbrola: mbrola: No such file or directory
mbrowrap error: write(): Broken pipe
Error: Could not load the specified mbrola voice file.
