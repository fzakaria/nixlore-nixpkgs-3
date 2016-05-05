From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] httpretty: working build for python3
Date: Thu, 05 May 2016 17:59:56 +0000
Message-ID: <14983.c217227164@nixpkgs.nixlore.dev>
In-Reply-To: <14983@nixpkgs.nixlore.dev>
References: <14983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14983#issuecomment-217227164
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adnelson one way to move things along is to always build things in a sandbox & build affected packages. That lowers the bar for merging things.
