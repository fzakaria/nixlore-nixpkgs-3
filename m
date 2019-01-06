From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iasl: 20180313 -> 20181213; patch xen to work with new acpica-tools
Date: Sun, 06 Jan 2019 12:53:18 +0000
Message-ID: <52541.c451739376@nixpkgs.nixlore.dev>
In-Reply-To: <52541@nixpkgs.nixlore.dev>
References: <52541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52541#issuecomment-451739376
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The xen patch was merged upstream in both xen 4.8.5 and 4.10.2, so it should be fine, and it can be removed on the next xen version bump.
