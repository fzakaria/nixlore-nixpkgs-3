From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Sun, 12 May 2019 12:38:22 +0000
Message-ID: <61321.c491592077@nixpkgs.nixlore.dev>
In-Reply-To: <61321@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#issuecomment-491592077
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we should probably also check why the failure with https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-491546026 can't be reproduced anymore, and drop the systemd patch referenced there, if it's not effective anymore.
