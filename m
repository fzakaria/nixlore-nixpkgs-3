From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: 67.0.1 -> 67.0.2
Date: Wed, 12 Jun 2019 09:10:08 +0000
Message-ID: <63016.c501188007@nixpkgs.nixlore.dev>
In-Reply-To: <63016@nixpkgs.nixlore.dev>
References: <63016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63016#issuecomment-501188007
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a wild suspicion that when many processes write into a shared stream (stdout+stderr), they might sometimes get an EAGAIN or something... but generally this is so rare that much SW can't handle the error.
