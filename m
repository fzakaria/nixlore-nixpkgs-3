From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run VM based test from March 2017 or so
Date: Tue, 10 Oct 2017 09:36:49 +0000
Message-ID: <30262.c335417680@nixpkgs.nixlore.dev>
In-Reply-To: <30262@nixpkgs.nixlore.dev>
References: <30262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30262#issuecomment-335417680
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably caused by Nix no longer permitting the creation of setuid/setgid files. The fix is 0996ea8a68096b596b27678dfdd0f4acde7b92de.
