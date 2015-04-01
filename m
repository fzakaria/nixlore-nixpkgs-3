From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make `ec2.metadata = true` by default
Date: Wed, 01 Apr 2015 16:55:46 +0000
Message-ID: <7115.c88553668@nixpkgs.nixlore.dev>
In-Reply-To: <7115@nixpkgs.nixlore.dev>
References: <7115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7115#issuecomment-88553668
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: 

Keeping secrets in userdata is probably something we shouldn't encourage, and although there are cases where locking down access to the instance credentials makes sense, it's probably not the common case.
