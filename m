From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgrey: init at 1.36
Date: Fri, 30 Sep 2016 11:43:36 +0000
Message-ID: <18452.c250724479@nixpkgs.nixlore.dev>
In-Reply-To: <18452@nixpkgs.nixlore.dev>
References: <18452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18452#issuecomment-250724479
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas yes: ideally, static ids would only be used if there are data portability or privacy concerns. If you think that's the case here, then by all means use a static id, but otherwise consider dynamic allocation.
