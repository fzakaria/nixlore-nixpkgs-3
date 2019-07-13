From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] proj: 5.2.0 -> 6.1.1
Date: Sat, 13 Jul 2019 13:30:16 +0000
Message-ID: <64551.c511122316@nixpkgs.nixlore.dev>
In-Reply-To: <64551@nixpkgs.nixlore.dev>
References: <64551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64551#issuecomment-511122316
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh saga_2_3_2 depends on a header file that was removed in proj 6xx. saga_2_3_2 doesn't seem to be used by anything, should i just remove it?
