From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Fri, 18 Dec 2026 02:58:50 +0000
Message-ID: <603760.r6403999247@nixpkgs.nixlore.dev>
In-Reply-To: <603760@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#pullrequestreview-6403999247
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218025850.wA8STL9Q2dWHuG-va2FwwbogLb8pN0Bm0WnJNzlTspQ@z>

Changes requested.

We usually go about this via a deprecation phase, I fully agree that initrd """secrets""" have to go nonetheless, but I think boot-critical items deserve a full deprecation cycle for 27.05 (we are at the start, so it's the time to land this) *then* we remove them for 27.11. All of that should be communicated from the get-go.
