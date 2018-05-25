From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dd-agent doesn't allow many config options
Date: Fri, 25 May 2018 07:20:54 +0000
Message-ID: <40980.c391965165@nixpkgs.nixlore.dev>
In-Reply-To: <40980@nixpkgs.nixlore.dev>
References: <40980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40980#issuecomment-391965165
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I show up on there is because I change the service completely then reverted it. In fact my upgrade had functionality to add arbitrary config: see https://github.com/NixOS/nixpkgs/commit/af096c8bff1e534be9c69f50eed13e6b48427d0e#diff-eea82e8ff527826a4fd689feb446902f . I don't know why there's no such thing in existing service.
