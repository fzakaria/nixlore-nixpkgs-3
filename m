From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs24Macport: fix SDK version issue
Date: Mon, 05 Sep 2016 23:18:17 +0000
Message-ID: <18307.c244820592@nixpkgs.nixlore.dev>
In-Reply-To: <18307@nixpkgs.nixlore.dev>
References: <18307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18307#issuecomment-244820592
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably, but I'm not sure how most packages negotiate the MIN, MAX, and deployment SDK targets. From what I've seen, they and other heuristics all get used. I'm not aware of a reason for us to add to the confusion by (mildly) misrepresenting what we provide.
