From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mosh fails to build when installing bash completions
Date: Thu, 23 Apr 2020 21:51:19 +0000
Message-ID: <85893.c618690582@nixpkgs.nixlore.dev>
In-Reply-To: <85893@nixpkgs.nixlore.dev>
References: <85893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85893#issuecomment-618690582
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The breaking commit is the bash-completion update from 2.9 to 2.10: d0b9212338b18b3c70b30b8cef8ae7736eafa6c5.

@peti @xfix 

Any idea how to resolve this?
