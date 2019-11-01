From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-cors: fix build
Date: Fri, 01 Nov 2019 20:38:16 +0000
Message-ID: <72479.r310684135@nixpkgs.nixlore.dev>
In-Reply-To: <72479@nixpkgs.nixlore.dev>
References: <72479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72479#pullrequestreview-310684135
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

although this allows for the tests to pass, is it invalidating the point of the tests? I'm not super familiar with flask-cors, but it could be making assumptions about when flask is meant to throw exceptions, just ignoring the tests might not assure that the package is still working correctly.
