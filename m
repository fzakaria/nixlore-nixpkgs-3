From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab backups fail
Date: Thu, 17 Oct 2019 19:52:42 +0000
Message-ID: <71124.c543335056@nixpkgs.nixlore.dev>
In-Reply-To: <71124@nixpkgs.nixlore.dev>
References: <71124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71124#issuecomment-543335056
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When comparing a broken installation with a fresh one, I saw that all files in /var/gitlab/state/config/initializers/ were missing, except extra-gitlab.rb, which is empty.
Copying the files from the fresh install fixes the broken one. What could cause them to go missing and how can we ensure that these file stay consistent?
