From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] firefox-esr-52: remove, it's EOL around now
Date: Thu, 30 Aug 2018 15:41:56 +0000
Message-ID: <45787.c417366091@nixpkgs.nixlore.dev>
In-Reply-To: <45787@nixpkgs.nixlore.dev>
References: <45787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45787#issuecomment-417366091
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main intention is to drop the `firefox-esr-52` attribute before 18.09 is released, so that people can't complain about removing attributes on a stable release.  (Or mark it insecure, as you suggest.)

Mozilla certainly claims 52.9 to be the last, though the current release probably isn't "insecure" yet, and there are [hints](https://support.mozilla.org/en-US/questions/1208803#question-reply) that a really critical vulnerability might still entice them to release more 52.9.x versions.
