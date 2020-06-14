From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go static compilation is broken
Date: Sun, 14 Jun 2020 13:32:58 +0000
Message-ID: <15399.c643767277@nixpkgs.nixlore.dev>
In-Reply-To: <15399@nixpkgs.nixlore.dev>
References: <15399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15399#issuecomment-643767277
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs about how to build static go binaries (both with and without `CGO`) with the nixpkgs-provided go compiler.

Currently, it just fails, so we should either make it work out of the box, or document how it can be used in its current state.
