From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package naming guidelines contradiction
Date: Fri, 22 Jan 2016 13:10:26 +0000
Message-ID: <12539.c173916415@nixpkgs.nixlore.dev>
In-Reply-To: <12539@nixpkgs.nixlore.dev>
References: <12539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12539#issuecomment-173916415
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still see no contradiction. The second paragraph says to append the string "git" to the _name_. It's not supposed to be part of the version. IMHO, those two paragraphs align perfectly. It's probably misleading, though, that the first paragraph uses the "svn" example in in a way that shouldn't be used, according to the second paragraph. Still, the example is used to illustrate a point about the structure of our package names and version strings; the first paragraph does _not_ say "append an svn suffix at the and", which would be a contradiction, indeed.
