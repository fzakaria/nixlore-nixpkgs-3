From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] WIP: xrdesktop packages & gnome-shell xrdesktop
Date: Sat, 28 Mar 2020 05:19:57 +0000
Message-ID: <83527.r383284949@nixpkgs.nixlore.dev>
In-Reply-To: <83527@nixpkgs.nixlore.dev>
References: <83527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83527#pullrequestreview-383284949
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Every `fetchgit` from gitlab could be replaced with
```
fetchFromGitLab {
  domain = "gitlab.freedesktop.org"
  owner = "";
  repo = "";
  rev = "";
  sha256 = ...;
};
```
