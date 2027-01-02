From: "brett" <brett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/audiobookshelf: harden systemd service
Date: Sat, 02 Jan 2027 01:11:24 +0000
Message-ID: <608527.c8295452907@nixpkgs.nixlore.dev>
In-Reply-To: <608527@nixpkgs.nixlore.dev>
References: <608527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608527#issuecomment-8295452907
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been running basically this same set on my server for a bit (minus PrivateTmp/PrivateUsers) and it's been fine. Playback and library scans work, nothing in the journal. `systemd-analyze security` went from 8.7 to 1.4. Would be nice to see it merged 👍
