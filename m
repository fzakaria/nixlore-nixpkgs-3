From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ripgrep-all: Doesn't explicitly reference dependencies such as zip/unzip and tesseract
Date: Wed, 18 Dec 2019 10:36:07 +0000
Message-ID: <75735.c566975539@nixpkgs.nixlore.dev>
In-Reply-To: <75735@nixpkgs.nixlore.dev>
References: <75735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75735#issuecomment-566975539
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: The error about the unsupported zip file is not due to a missing dependency, but rather due to the Rust zip library used by ripgrep-all. See https://github.com/mvdnes/zip-rs/issues/108
