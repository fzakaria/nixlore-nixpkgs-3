From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libguestfs fails install test on unstable
Date: Fri, 08 Mar 2019 12:59:31 +0000
Message-ID: <55656.c470920098@nixpkgs.nixlore.dev>
In-Reply-To: <55656@nixpkgs.nixlore.dev>
References: <55656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55656#issuecomment-470920098
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@etu Is the build of libguestfs still failing for you? It's working on my side now and I have a way to prevent it from building so I'm inclined to close this issue as fixed. I was waiting for a new version of unstable but it seems that it's stuck behind a bunch of builds.

I think that the changes in the backports mentioned in #56448 also that this means libguestfs will be built by hydra as well and possibly end up in the binary cache which would speed things up.
