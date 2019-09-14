From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpart0: fix build
Date: Sat, 14 Sep 2019 04:24:53 +0000
Message-ID: <68695.c531447688@nixpkgs.nixlore.dev>
In-Reply-To: <68695@nixpkgs.nixlore.dev>
References: <68695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68695#issuecomment-531447688
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer: Note that the duplicates are intentional here because we want to make sure that we never upgrade these packages as it breaks the NixOps bootstrap process for the Hetzner backend. I know that ideally we want to switch to nixpart 1.0 without the monkey patching, but that's not ready yet.
