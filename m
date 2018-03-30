From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elm packages and toolchain currently broken
Date: Fri, 30 Mar 2018 11:35:16 +0000
Message-ID: <38023.c377506734@nixpkgs.nixlore.dev>
In-Reply-To: <38023@nixpkgs.nixlore.dev>
References: <38023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38023#issuecomment-377506734
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @domenkozar, who last fixed this build in #22932.  It looks like the `http-client` override that was added there in afb7d04dd6c08e86bff7fca44d4a4832a29c47bc is one of the two things that's breaking now.
