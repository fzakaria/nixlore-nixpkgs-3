From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add jenkins continuous integration server and user.
Date: Thu, 27 Feb 2014 11:19:38 +0000
Message-ID: <1831.c36232255@nixpkgs.nixlore.dev>
In-Reply-To: <1831@nixpkgs.nixlore.dev>
References: <1831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1831#issuecomment-36232255
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason to have this much configurability for the jenkins user? Usually services just unconditionally create a daemon user with a fixed name and uid and other settings unless more flexibility is actually needed.
