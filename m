From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gettext.sh
Date: Wed, 17 Feb 2016 16:18:21 +0000
Message-ID: <13072.c185279899@nixpkgs.nixlore.dev>
In-Reply-To: <13072@nixpkgs.nixlore.dev>
References: <13072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13072#issuecomment-185279899
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk3 seems to need a xml-enabled gettext. I assume we will just replace gettext by libxml2 in that case... but this exactly was a signal not to hurry with the update into the next master evaluation.
