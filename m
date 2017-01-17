From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP, don't merge] make-disk-image: change to be less VM-centric
Date: Tue, 17 Jan 2017 10:40:38 +0000
Message-ID: <21943.c273100941@nixpkgs.nixlore.dev>
In-Reply-To: <21943@nixpkgs.nixlore.dev>
References: <21943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21943#issuecomment-273100941
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The slowness comes from the fact that EC2 doesn't use nested virtualization. This is hurting me as well, having 1h cycles to deploy a change is painful. With this and some improvements to image generation we could get down to a few minutes.

I wonder what @obadz think about this :)
