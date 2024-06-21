From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dconf: Allow creating custom databases
Date: Fri, 21 Jun 2024 05:50:24 +0000
Message-ID: <54150.c2182047678@nixpkgs.nixlore.dev>
In-Reply-To: <54150@nixpkgs.nixlore.dev>
References: <54150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54150#issuecomment-2182047678
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that `extraGSettingsOverrides` does is schema validation. So ideally, we would have a high-level GSettings module, that checks provided settings against specified schemas. **Edit:** Opened https://github.com/NixOS/nixpkgs/issues/321438

Deprecation will also include writing docs.
