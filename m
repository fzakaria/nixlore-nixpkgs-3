From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] WIP: remove PIL as dependency
Date: Tue, 08 Dec 2015 15:37:58 +0000
Message-ID: <11553.c162920637@nixpkgs.nixlore.dev>
In-Reply-To: <11553@nixpkgs.nixlore.dev>
References: <11553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11553#issuecomment-162920637
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow `nox-review` wants to rebuild more than seems necessary to me.
Anyway, it seems (correct me if I'm wrong!) that there are no packages left accidentally still depending on `pil`.
