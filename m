From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android-Studio cannot GPG sign
Date: Thu, 02 May 2019 21:28:07 +0000
Message-ID: <60433.c488838629@nixpkgs.nixlore.dev>
In-Reply-To: <60433@nixpkgs.nixlore.dev>
References: <60433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60433#issuecomment-488838629
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Android Studio runs in an FHS environment, and IDEA doesn't. The derivation needs `gpg` in its inputs in order to run it within the FHS env.
