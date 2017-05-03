From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtmanager: disable openstack support by default
Date: Wed, 03 May 2017 18:35:05 +0000
Message-ID: <25481.c298997755@nixpkgs.nixlore.dev>
In-Reply-To: <25481@nixpkgs.nixlore.dev>
References: <25481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25481#issuecomment-298997755
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth if virtinst works without glanceclient then that's an even better solution. Just make sure you keep a commit per package you touch.
