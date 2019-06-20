From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 18 -> 19 and update why3
Date: Thu, 20 Jun 2019 09:20:34 +0000
Message-ID: <63494.c503949650@nixpkgs.nixlore.dev>
In-Reply-To: <63494@nixpkgs.nixlore.dev>
References: <63494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63494#issuecomment-503949650
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now it's not, but it feels like that's the right way to do it. Instead I just make sure to install the provers as well so they're in the path. How would we go about making why3 use absolute paths? I feel like we could either replace relative paths in the config or we could generate the config by hand. Thoughts?
