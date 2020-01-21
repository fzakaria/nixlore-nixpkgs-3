From: "Zhen-hao" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres ensurePermissions not working
Date: Tue, 21 Jan 2020 05:15:58 +0000
Message-ID: <77515.c576521692@nixpkgs.nixlore.dev>
In-Reply-To: <77515@nixpkgs.nixlore.dev>
References: <77515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77515#issuecomment-576521692
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thanks! 
We didn't create a Linux user for each app role. They share the same user. 
Maybe we can change that.
