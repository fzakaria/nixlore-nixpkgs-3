From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bcachefs-tools: 1.39.7 -> 1.40.2
Date: Tue, 22 Dec 2026 11:04:43 +0000
Message-ID: <601905.c7948264211@nixpkgs.nixlore.dev>
In-Reply-To: <601905@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#issuecomment-7948264211
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this and I believe every update of ZFS too needs  be backported, as we backport kernel upgrades. 

@wolfgangwalther wasn't there a plan to automatically label PRs for backport of some packages (like browsers)? Like a GitHub Action thingy?
