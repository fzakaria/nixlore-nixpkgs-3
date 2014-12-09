From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPU hang with Intel graphics card and Chromium
Date: Tue, 09 Dec 2014 18:59:08 +0000
Message-ID: <5272.c66336851@nixpkgs.nixlore.dev>
In-Reply-To: <5272@nixpkgs.nixlore.dev>
References: <5272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5272#issuecomment-66336851
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the benefit of anyone who might be experiencing the same problem, starting chromium with `chromium --disable-gpu` (or disabling GPU acceleration in the settings) seems to be a workaround for the issue, if you don't need that feature.
