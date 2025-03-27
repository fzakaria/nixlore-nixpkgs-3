From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Thu, 27 Mar 2025 23:16:42 +0000
Message-ID: <67576.c2759768945@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2759768945
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased, ensuring the individual commits build. Also re-added the `gimp2` (now unmaintained) for people who still need the old version.

It should now be ready except for the [Darwin issue](https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2737766941).
