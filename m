From: "csbrandt" <csbrandt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner.service not recocnized by gitlab
Date: Thu, 18 Oct 2018 15:13:39 +0000
Message-ID: <48668.c431048253@nixpkgs.nixlore.dev>
In-Reply-To: <48668@nixpkgs.nixlore.dev>
References: <48668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48668#issuecomment-431048253
X-GitHub-Login: csbrandt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is solved by running `gitlab-runner register` manually on the instance you wish to register a runner on. Essentially you need to manually provide the configuration options. This should be handled automatically as suggested in #43013
