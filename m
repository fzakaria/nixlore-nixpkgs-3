From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastrpc: init at 1.0.10
Date: Fri, 18 Dec 2026 16:55:10 +0000
Message-ID: <595228.c7847323855@nixpkgs.nixlore.dev>
In-Reply-To: <595228@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228#issuecomment-7847323855
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218165510.NsYCM2GHy8disWoperaN7ki0zlgnCguz3-AT_mWuQPw@z>

> @EpicEric , I've address the feedback. @dmfrpro , canv you test the updated package on your x2 elite?

sure, could you also please consider adding nixos module? See https://github.com/dmfrpro/glymur-hardware - I did some refactor, you can kang the whole code

I'm also trying to upstream 2 bugs related to udev rules & hardcoder FHS paths, so we should probably wait till 1.0.11 bump
