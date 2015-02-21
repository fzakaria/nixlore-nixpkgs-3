From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler: hash mismatch of source
Date: Sat, 21 Feb 2015 18:09:46 +0000
Message-ID: <6326.c75384113@nixpkgs.nixlore.dev>
In-Reply-To: <6326@nixpkgs.nixlore.dev>
References: <6326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6326#issuecomment-75384113
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chrooting is irrelevant, as AFAIK fixed-output derivations are never chrooted, and they have network access, etc. Better discuss this just on #6409, as there are some more relevant discussions about leaveDotGit.
