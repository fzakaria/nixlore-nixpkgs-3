From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing kdesu
Date: Fri, 23 Mar 2018 11:42:02 +0000
Message-ID: <28426.c375633210@nixpkgs.nixlore.dev>
In-Reply-To: <28426@nixpkgs.nixlore.dev>
References: <28426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28426#issuecomment-375633210
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@silverhook  pkexec <application_name>. Apparently this is the modern version of sudo for desktop that provides consistent and secure rights elevation. But there should be a policy file for application, that outlines specifics. For example, I had problem with gsmartcontrol that tried to locate various graphical sudo frontends, but they are not installed on nixos. However, when I created a bug, the one of members hinted about new version of gsmartcontrol - and new version has pkexec support.
