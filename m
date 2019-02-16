From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make kubernetes dns addon more configurable
Date: Sat, 16 Feb 2019 09:10:52 +0000
Message-ID: <55834.r204512754@nixpkgs.nixlore.dev>
In-Reply-To: <55834@nixpkgs.nixlore.dev>
References: <55834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55834#pullrequestreview-204512754
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The more generic option, I think should have a more generic description as well. Consider something along the lines of:
```
description = ''
  Controls the addon manager reconciliation mode for the DNS addon.
  See: <link
  xlink:href="https://github.com/kubernetes/kubernetes/blob/master/cluster/addons/addon-manager/README.md"/>
'';
```
