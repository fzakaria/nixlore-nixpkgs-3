From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] llvm_39: fix on darwin
Date: Sat, 24 Sep 2016 14:04:54 +0000
Message-ID: <18907.c249366548@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907#issuecomment-249366548
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I, too, used to prefer that, but one can run into name collisions (or near collisions), so I've been trying out maintaining the name hierarchy for the past few months and found it easier to work with.
