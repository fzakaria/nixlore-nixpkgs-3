From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk3: segfault on Darwin
Date: Thu, 16 Mar 2017 08:28:37 +0000
Message-ID: <23946.c286988996@nixpkgs.nixlore.dev>
In-Reply-To: <23946@nixpkgs.nixlore.dev>
References: <23946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23946#issuecomment-286988996
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try to export `DYLD_FRAMEWORK_PATH=/System/Library/Frameworks` before running the executable. See #12346.
