From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg fails to use yubikey
Date: Sat, 25 Apr 2020 13:31:28 +0000
Message-ID: <85127.c619380172@nixpkgs.nixlore.dev>
In-Reply-To: <85127@nixpkgs.nixlore.dev>
References: <85127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85127#issuecomment-619380172
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest unstable is still broken but now it seems the fix here doesn't help anymore.

-- Update
Seems something is wrong with pinentry-gnome3 rather. Switched to gtk2-version for now.
