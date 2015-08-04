From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ati-drivers: update to Catalyst 15.7 and fix building with recent kernels
Date: Tue, 04 Aug 2015 01:14:36 +0000
Message-ID: <9094.c127445968@nixpkgs.nixlore.dev>
In-Reply-To: <9094@nixpkgs.nixlore.dev>
References: <9094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9094#issuecomment-127445968
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like my fix for 3.18 broke 3.14. I'm working on adding a conditional compilation to fix this...
