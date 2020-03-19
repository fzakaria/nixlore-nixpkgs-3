From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] demo of nixpkgs-fmt 35ae8e6498e23d1b05091976acc0ae2a6f749096
Date: Thu, 19 Mar 2020 10:27:56 +0000
Message-ID: <82932.c601103861@nixpkgs.nixlore.dev>
In-Reply-To: <82932@nixpkgs.nixlore.dev>
References: <82932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82932#issuecomment-601103861
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is evaluation failure caused by a merge problem, or by the original revision being broken?

Random observation: switch-like «else if» chains are better off without ever-increasing indent level. Not sure what is the best criterion; maybe «else» with the body containing only an «if» (possibly with another «else») should be indented as a special «else+if» thing?
