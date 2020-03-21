From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bigbluebutton: init at 2.2.2
Date: Sat, 21 Mar 2020 12:31:28 +0000
Message-ID: <83071.c602037697@nixpkgs.nixlore.dev>
In-Reply-To: <83071@nixpkgs.nixlore.dev>
References: <83071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83071#issuecomment-602037697
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't find any good instructions on how to actually build the beast from source. Perhaps this script is somewhat useful: https://github.com/bigbluebutton/bigbluebutton/blob/develop/bbb.sh

I couldn't find any packaging for this in Debian/Ubuntu nor Arch/AUR, so no help from there. If I understood correctly, the official installation instruction are just about using their own pre-built binary and then setting up all the stuff on the server to make it work: https://docs.bigbluebutton.org/2.2/install.html So there are no instructions on building from source.

I suppose it uses gradle at least for some components. Not quite sure how to handle that..

Any help, comments and ideas how to package this are very much appreciated.
