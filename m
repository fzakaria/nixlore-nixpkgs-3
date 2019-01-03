From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsPackages.shrink-whitespace.src returns 404
Date: Thu, 03 Jan 2019 08:00:38 +0000
Message-ID: <53280.c451075437@nixpkgs.nixlore.dev>
In-Reply-To: <53280@nixpkgs.nixlore.dev>
References: <53280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53280#issuecomment-451075437
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this happens because the  Gitlab archive api mishandles repository names which include dots https://gitlab.com/gitlab-org/gitlab-ce/issues/38537. See also https://github.com/NixOS/nixpkgs/pull/53073
