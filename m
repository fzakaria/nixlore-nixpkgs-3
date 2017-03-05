From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is travis broken?
Date: Sun, 05 Mar 2017 19:03:52 +0000
Message-ID: <23524.c284251836@nixpkgs.nixlore.dev>
In-Reply-To: <23524@nixpkgs.nixlore.dev>
References: <23524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23524#issuecomment-284251836
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't follow. It builds on whatever platform travis is running, e.g., amd64. This is why we have a separate macos test. I expect we'd need to add something similar for i686.
