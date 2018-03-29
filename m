From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git credential-osxkeychain does not appear to work [ darwin ]
Date: Thu, 29 Mar 2018 06:46:48 +0000
Message-ID: <36223.c377138917@nixpkgs.nixlore.dev>
In-Reply-To: <36223@nixpkgs.nixlore.dev>
References: <36223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36223#issuecomment-377138917
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this. One thing that should happen when first doing this is that the dialog opens asking if the app can access your keychain. Perhaps this is not happening? Some AV or enterprise config profilsmes might disable this feature for unknown binaries.
