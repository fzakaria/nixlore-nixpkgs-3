From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: Include `plasma-welcome` in KDE Plasma module
Date: Sat, 19 Dec 2026 09:10:04 +0000
Message-ID: <604575.c7864405310@nixpkgs.nixlore.dev>
In-Reply-To: <604575@nixpkgs.nixlore.dev>
References: <604575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604575#issuecomment-7864405310
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing plasma-welcome attempts to set up actually makes sense to do on NixOS, as it's all managed by your NixOS config. Not shipping it is a deliberate decision. Why do you actually want it?
