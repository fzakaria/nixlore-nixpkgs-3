From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: Virtual machines fail to start.
Date: Tue, 13 Aug 2019 01:30:16 +0000
Message-ID: <65564.c520653675@nixpkgs.nixlore.dev>
In-Reply-To: <65564@nixpkgs.nixlore.dev>
References: <65564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65564#issuecomment-520653675
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace See the bisect log - I tested with latest master from some hours ago (was at 984851a9bfa3a7b5dacb436d7686f2f09b5e2e85 at this time, so your commit was included) - it didn't fix that failure.
