From: "bobot" <bobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 18 -> 19 and update why3
Date: Thu, 20 Jun 2019 11:57:07 +0000
Message-ID: <63494.c503997037@nixpkgs.nixlore.dev>
In-Reply-To: <63494@nixpkgs.nixlore.dev>
References: <63494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63494#issuecomment-503997037
X-GitHub-Login: bobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can hard-code their path in `why3 config` so that they are found even if they are not in the path.
