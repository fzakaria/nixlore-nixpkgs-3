From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel 0.4 doesn't build on Darwin
Date: Wed, 03 Jan 2018 14:22:01 +0000
Message-ID: <30590.c355023103@nixpkgs.nixlore.dev>
In-Reply-To: <30590@nixpkgs.nixlore.dev>
References: <30590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30590#issuecomment-355023103
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it really insists on there being an SDK path, we do actually have a fake `xcrun` that returns sensible data for our pure toolchain. Just include `xcbuild` in your `buildInputs`.
