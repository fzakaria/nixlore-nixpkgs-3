From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octave: Try to use build with Qt5
Date: Wed, 20 Mar 2019 14:53:18 +0000
Message-ID: <57950.c474866905@nixpkgs.nixlore.dev>
In-Reply-To: <57950@nixpkgs.nixlore.dev>
References: <57950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57950#issuecomment-474866905
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I would do: I would add two packages where octave is build with Qt5.12 instead of Qt4 and add them to the top-level as `octaveQt5` and `octaveQt5Full`. This way users do not automatically download Qt5 when upgrading their stuff but get the option to do the switch to the Qt5-version of octave.

Comments on this idea?
