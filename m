From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gimp fails to build on macOS Catalina
Date: Wed, 08 Jan 2020 21:17:45 +0000
Message-ID: <76720.c572260938@nixpkgs.nixlore.dev>
In-Reply-To: <76720@nixpkgs.nixlore.dev>
References: <76720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76720#issuecomment-572260938
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`shared-mime-info` is the build that is failing here, and it kills the Coq build as well.

This package broke between 20191113_070954 and 20191130_091506.
