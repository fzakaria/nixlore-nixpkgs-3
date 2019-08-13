From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] seadrive-gui: init at 1.0.7, seadrive-daemon: init at 1.0.7
Date: Tue, 13 Aug 2019 03:02:16 +0000
Message-ID: <66540.r274038260@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540#pullrequestreview-274038260
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for choosing to contribute to nixpkgs! There are a few things to work through on this PR before we can merge but there are plenty of people who can answer questions you might have.

The initial questions/concerns with this PR for me are all of the custom package versions. Sometimes packages (especially proprietary ones) have fairly specific requirements and custom libs are a part of that, but often times we can work around those limitations using the tools we have at our disposal in nixpkgs.

Please see the questions/comments I have left as a review on this PR and let me know if you require any clarification.
