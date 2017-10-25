From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk : init at 2.0.3
Date: Wed, 25 Oct 2017 11:40:12 +0000
Message-ID: <30750.c339302045@nixpkgs.nixlore.dev>
In-Reply-To: <30750@nixpkgs.nixlore.dev>
References: <30750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30750#issuecomment-339302045
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kuznero it's just generally a preference we have in nixpkgs. If you look, the vast majority of our packages (I'd bet over 99%) are built from source because it affords us more flexibility (we can apply on-the-fly patches to them, they're more pleasant to audit, less trust of other people's build infrastructure, etc.), even if it's more up-front work. Not saying you need to do the work, TBC, but at some point I'd want us to get some good automation around .NET package dependencies so that it isn't much work to make a build like this work. For now this is definitely fine 😄
