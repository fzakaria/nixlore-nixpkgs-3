From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Firefox: do not crash on print dialog.
Date: Sat, 13 Jan 2018 12:15:10 +0000
Message-ID: <30242.c357430576@nixpkgs.nixlore.dev>
In-Reply-To: <30242@nixpkgs.nixlore.dev>
References: <30242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30242#issuecomment-357430576
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I updated to only include the space change in optionals. This PR now boils down to a minor nitpick because no one ever had an issue with this, so I guess no one ever disables ffmpegSpport.
