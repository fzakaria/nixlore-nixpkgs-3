From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] django: CVE-2019-3498
Date: Wed, 30 Jan 2019 23:43:58 +0000
Message-ID: <54940.c459156592@nixpkgs.nixlore.dev>
In-Reply-To: <54940@nixpkgs.nixlore.dev>
References: <54940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54940#issuecomment-459156592
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested every dependency except sage (to which this change shouldn't make any difference) using `nix-review`. The reported failures (python27Packages.buildbot python27Packages.buildbot-full python27Packages.buildbot-plugins.console-view python27Packages.buildbot-plugins.grid-view python27Packages.buildbot-plugins.waterfall-view python27Packages.buildbot-plugins.wsgi-dashboards python27Packages.buildbot-ui python27Packages.django-sites python27Packages.django_evolution python27Packages.django_silk python37Packages.buildbot python37Packages.buildbot-full python37Packages.buildbot-plugins.console-view python37Packages.buildbot-plugins.grid-view python37Packages.buildbot-plugins.waterfall-view python37Packages.buildbot-plugins.wsgi-dashboards python37Packages.buildbot-ui python37Packages.django-sites python37Packages.django_silk python37Packages.djmail) are also present in the `master` branch. I can also confirm that `sage.quicktest` builds fine.
