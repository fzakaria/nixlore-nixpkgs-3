From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm service: Install SDDM when enabling it as a display manager
Date: Sun, 09 Oct 2016 21:23:47 +0000
Message-ID: <19404.c252513568@nixpkgs.nixlore.dev>
In-Reply-To: <19404@nixpkgs.nixlore.dev>
References: <19404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19404#issuecomment-252513568
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, are you sure this is the right solution, given that `execCmd = "exec ${sddm}/bin/sddm"` (i.e., it shouldn't need to be in system PATH for the job to start).

cc @abbradar
