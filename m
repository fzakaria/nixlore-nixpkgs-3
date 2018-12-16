From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.12.3 -> 1.13.1
Date: Sun, 16 Dec 2018 13:06:06 +0000
Message-ID: <51896.c447641895@nixpkgs.nixlore.dev>
In-Reply-To: <51896@nixpkgs.nixlore.dev>
References: <51896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51896#issuecomment-447641895
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the module itself is fine, but the test cases were failing due to an unsupported alpha feature: `BoundServiceAccountTokenVolume`. I can accept that the module doesn't yet support this feature, but I think we should disable alpha features in the tests (see #52365). And then; let's progress with this PR :)  ... @nicknovitski Yes, I think you should update this PR to 1.13.1 and keep it open.
