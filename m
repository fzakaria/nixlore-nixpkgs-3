From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeglut: 3.0.0 -> 3.2.0
Date: Thu, 26 Sep 2019 17:30:55 +0000
Message-ID: <69531.r293886401@nixpkgs.nixlore.dev>
In-Reply-To: <69531@nixpkgs.nixlore.dev>
References: <69531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69531#pullrequestreview-293886401
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Upstream regression caused GL/glut.h to disappear from the install (already fixed upstream). We must either patch or ask upstream to make another release.
