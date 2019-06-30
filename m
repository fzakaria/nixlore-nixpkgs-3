From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django_taggit: fix build, enable tests
Date: Sun, 30 Jun 2019 19:17:00 +0000
Message-ID: <63224.r256087125@nixpkgs.nixlore.dev>
In-Reply-To: <63224@nixpkgs.nixlore.dev>
References: <63224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63224#pullrequestreview-256087125
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed this version for a project that I'm starting work on (which depends on wagtail which depends on django_taggit).  I have successfully built the package with both the default Django and with Django 2.2, and have run the project with the 2.2 version and everything seems to be working.
