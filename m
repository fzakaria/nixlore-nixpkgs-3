From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Gazebo multi-robot simulator and dependencies to nixpkgs
Date: Wed, 24 Feb 2016 19:28:04 +0000
Message-ID: <13085.c188418448@nixpkgs.nixlore.dev>
In-Reply-To: <13085@nixpkgs.nixlore.dev>
References: <13085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13085#issuecomment-188418448
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At present, I am using them only in Gazebo, but the libraries are for general use. Later, I have plans to attempt put together some other robotics packages, perhaps including [ROS](http://www.ros.org/) & [ROS 2](http://www.ros2.org/). When I do so, I might want to put all of the Open-Source Robotics Foundation projects into a single namespace, because then we will have genuinely many of them. Can I determine the preferred layout in a new PR for those additions when I get to them? I'm not sure I can know yet what the best structure is.
