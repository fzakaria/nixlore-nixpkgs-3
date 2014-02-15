From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix fish propagatedBuildInputs
Date: Sat, 15 Feb 2014 11:21:32 +0000
Message-ID: <1677.c35153431@nixpkgs.nixlore.dev>
In-Reply-To: <1677@nixpkgs.nixlore.dev>
References: <1677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1677#issuecomment-35153431
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed to master with a change to meta.description (remove package name and '.' at the end), fixed conflict with the berkely db4 => db change that was just merged and included the 'bc => ${bc}/bin/bc' fixup you had in the earlier version (which I had cached).
